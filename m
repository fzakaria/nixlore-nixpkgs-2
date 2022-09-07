From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nuget-to-nix does not understand powershellgallery.com API
Date: Wed, 07 Sep 2022 22:18:28 +0000
Message-ID: <190202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190202
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When used with packages where `.nupkg.metadata` contains `"source": "https://www.powershellgallery.com/api/v2/"`, nuget-to-nix tries to parse the (XML) response of requests to that location as JSON, and correspondingly fails badly.

Microsoft themselves have packages hosted on PowerShellGallery; it is thus a canonically important source to support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `dotnet nuget restore` to create a local cache with the modules described at 
https://github.com/PowerShell/PowerShell/blob/918bb8c952af1d461abfc98bc709a1d359168a1c/src/Modules/PSGalleryModules.csproj
2. Attempt to use nuget2nix to build a `deps.nix` file describing the contents of this cache.
3. Watch the fireworks as jq attempts to parse an XML document as JSON:
   ```
   + [[ ! -d https://www.powershellgallery.com/api/v2/ ]]
   ++ curl -n --fail https://www.powershellgallery.com/api/v2/
   ++ jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"'
     % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                    Dload  Upload   Total   Spent    Left  Speed
   100   338  100   338    0     0   2814      0 --:--:-- --:--:-- --:--:--  2816
   parse error: Invalid numeric literal at line 1, column 6
   ```

### Expected behavior

The provided API should be implemented. For `packagemanagement/1.4.7/packagemanagement.1.4.7.nupkg`, this means we should do a HTTP request to `https://www.powershellgallery.com/api/v2/Packages(Id='packagemanagement',Version='1.4.7')`, and the URL at `/{http://www.w3.org/2005/Atom}content/@src` as the download location (in this case, `https://www.powershellgallery.com/api/v2/package/PackageManagement/1.4.7` -- note that there is a HTTP redirect from this location to a dynamically-selected mirror, so we depend on fetchurl using `--location`).

One can also potentially extract `/{http://schemas.microsoft.com/ado/2007/08/dataservices/metadata}properties/{http://schemas.microsoft.com/ado/2007/08/dataservices}PackageHash` (and `PackageHashAlgorithm`) to get the checksum of the package from that same file, to avoid any need to download the package and trust its checksum at download time.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@IvarWithoutBones

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
charles:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(chaduffy): `"nixpkgs-22.05-darwin, nixpkgs-unstable"`
 - channels(root): `"nixpkgs-22.05-darwin, nixpkgs-unstable"`
 - nixpkgs: `/Users/charles/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190202

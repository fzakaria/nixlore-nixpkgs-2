From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Thu, 24 Nov 2022 10:10:18 +0000
Message-ID: <200664.rc1031327301@nixpkgs.nixlore.dev>
In-Reply-To: <200664.patch.e23dc698987b@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev> <200664.patch.e23dc698987b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#discussion_r1031327301
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -327,6 +373,10 @@ stdenv.mkDerivation rec {
>        sed -i -e "s,/usr/local/sbin,/run/vmware/bin," "$out/$lib"
>      done
>  
> +    ${lib.optionalString enableMacOSGuests ''

Add something like
```
    echo "Running VMware Unlocker"
```

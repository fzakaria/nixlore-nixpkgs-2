From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: Blazor ServerApp fails inside dockerTools
Date: Thu, 22 Jun 2023 12:18:19 +0000
Message-ID: <239187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239187
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are multiple issues here that I can't work out:  
- The Blazor app that is being shown here will not load the stylesheet or other resources only when run inside a nix docker container.
- I can't work out how to make it so that .NET can create/access
a .aspnet folder for its Data Protection Key management. (Not breaking, I set the key storage to use the Ephemeral option)

I have included a repo that has an example of this happening with details for seeing it yourself at [dockerTools-Blazor-Issue](https://github.com/Zylanx/dockerTools-Blazor-Issue)

I'm sure this is likely just some dumb user error, but I haven't been able to work out what is happening, and dotnet doesn't provide any useful error messages either.
Apologies if this is the wrong place to post this, but I can't work out what is happening at all.

### Steps To Reproduce
You can see my example at the above repo.

Steps to reproduce the behavior:
1. Create a dotnet Blazor ServerApp project and create a derivation for it
2. Run it directly and see that all the content loads correctly
3. Use dockerTools.buildLayeredImage to make a docker image and run the container
The CSS will not load correctly, nor any other resource. It also mentions there is an unhandled exception, but none that seem to change anything when "fixed".

### Expected behavior
The repo linked above also shows the expected behaviour, otherwise:
It is expected that the stylesheet and other resources would be loaded like they are when being run directly or when built and run with a normal Dockerfile.

### Screenshots
Nix docker:
![image](https://github.com/NixOS/nixpkgs/assets/32674125/a8542942-1432-47b7-ab96-6d1153af02e8)

Dockerfile and directly run:
![image](https://github.com/NixOS/nixpkgs/assets/32674125/8373e601-215c-4bff-9928-1f469eb739b7)

### Notify maintainers
Unsure who would be relevant to notify.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.2, NixOS, 23.05 (Stoat), 23.05pre484309.0470f36b02e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(zyl): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239187

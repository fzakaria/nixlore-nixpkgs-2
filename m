From: "plarpoon" <plarpoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Fri, 13 Oct 2023 16:39:45 +0000
Message-ID: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: dotnet-sdk - dotnet-runtime - dotnet-aspnetcore
- Latest released version: 7.0
- Current version on the unstable channel: 6.0 LTS
- Current version on the stable/release channel: 6.0 LTS
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@kuznero @mdarocha 

-----
## After further discussion in this very same issue we decided to just add the **-sts** and **-lts** aliases. You can find here below the original "_first post_" with all the previous information.
-----

Hi all, this is my first issue in here so I hope I am doing everything right.

I just noticed that there is a bit of confusion with the naming and packaging of .NET and I would have liked to discuss with you if there was a possibility of changing it to the same naming and versioning scheme that [Microsoft uses](https://dotnet.microsoft.com/en-us/download).

I have noticed that at the moment we have a dotnet-runtime and dotnet-sdk packages that are running the 6.0 version, which is the LTS. I would like to call that one LTS.

We then have dotnet-runtime_7 and dotnet-sdk_7 which are actually the stable releases and shouldn't require to be mentioned the version 7 to be installed.

We then have dotnet-runtime_8 and dotnet-sdk_8 which except for the version number being different have the same exact schema as for the stable version but are in reality the preview version of version 8.

Same exact thing happening for the aspnetcore packages

I suggest we do as follows:

rename:
**dotnet-runtime** => **dotnet-runtime-lts**
**dotnet-sdk** => **dotnet-sdk-lts**
**dotnet-aspnetcore** => **dotnet-aspnetcore-lts**

**dotnet-runtime_7** => **dotnet-runtime**
**dotnet-sdk_7** => **dotnet-sdk**
**dotnet-aspnetcore_7** => **dotnet-aspnetcore**

**dotnet-runtime_8** => **dotnet-runtime-preview**
**dotnet-sdk_8** => **dotnet-sdk-preview**
**dotnet-aspnetcore_8** => **dotnet-aspnetcore-preview**

I am obviously open to critique in case you think this is not a good idea but at the moment I genuinely believe this is the healthiest thing to do for several reasons.

1) We would keep naming parity with Microsoft making it clear at first sight what are we looking for when searching for packages. This is especially nice for very new users like me that are just discovering Nix for the first time 😃 

2) The numbers are just going to increase and sooner or later we will have a big amount of version in our packages without a proper schema. With this change we would be able to always pin in our configuration files to always install either from the stable, preview or lts channel. If for some reason we need an old unsupported version we can always just install them by selecting "**dotnet-sdk_6**" like we have now!

I believe this would definitely improve the current situation, if I can be of any help please let me know! Ping me at will and we can chat here or any other social networks, I am almost always available!

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260915

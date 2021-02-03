From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 22:37:17 +0000
Message-ID: <100655.c772874479@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772874479
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because the Vulkan loader, and by extension pressure-vessel, looks for ICDs in the XDG variable's paths, which contain those you mentioned. I think adding them to the steam expression and setting `VK_ICD_FILENAMES` to a list of paths for each ICD should solve that, its what I had already done at least. Also, The paths are resolved inside the bwrap, so I think hard coding `/usr/share/vulkan/icd.d/...` works best.

Also, the ICDs themselves, at least when I did it, could not contain nix prefixed paths, they had to be replaced with the global original. Take a look at my `steam/fhsenv.nix`, the variable is in the `profile` attribute and the renaming of the ICDs contents is in `extraBuildCommands`.

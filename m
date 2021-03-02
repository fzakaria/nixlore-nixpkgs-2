From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 02 Mar 2021 16:28:26 +0000
Message-ID: <114024.c789034564@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-789034564
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon inspecting your logs and comparing to mine, plus taking a new look at your config, these are my thoughts:

- The only errors I could find in the logs, other than DXVK not finding the adapter, were things like:
  ```
  13247:	/overrides/lib/i386-linux-gnu/vulkan_imp_layer/steamoverlayvulkanlayer.so: error: symbol lookup error: undefined symbol: vkNegotiateLoaderLayerInterfaceVersion (fatal)
  ```
  But I'm not sure what this means. It says `(fatal)`, but ld.so seems to continue its linkage. Plus, they all seem to be related to Steam's overlay, which, to my understanding, we don't have control over, other than enable/disable in Steam.
- Your proton log looks very similar to mine, no apparent errors and all, it just fails in finding the adapter for some reason...
- I couldn't find the following in your config:
  ```nix
  hardware.opengl.enable = true;
  hardware.opengl.driSupport32Bit = true;
  hardware.opengl.driSupport = true;
  ```
  The first two should be enabled by `programs.steam.enable = true;`, but the third isn't, maybe that's an error on our part. It was like that before my edits, but I can't see a reason why it shouldn't enable both DRI options.
- I think you might have tried this, but is older proton also not working? 5.0 and downward, 5.9-GE-8-ST if you want to test with GloriousEggroll's version.
- Also, just as a sanity check, do `vulkaninfo` and `steam-run vulkan-info` point to anything problematic?

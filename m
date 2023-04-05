From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vulkan-sdk: 1.3.239 -> 1.3.243
Date: Wed, 05 Apr 2023 12:01:34 +0000
Message-ID: <224485.c1497371549@nixpkgs.nixlore.dev>
In-Reply-To: <224485@nixpkgs.nixlore.dev>
References: <224485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224485#issuecomment-1497371549
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says [6cc536e](https://github.com/NixOS/nixpkgs/commit/6cc536eb1d45960ba6ce4244945f35c843a1d1ec) `vulkan-headers: 1.3.239.0 -> 1.3.243.0` broke `libplacebo` (`mpv` depend) in `staging` as:
> 
> ```
> $ nix build --no-link -f. libplacebo -L
> ...
> libplacebo> src/utils_gen.c: In function 'vk_res_str':
> libplacebo> src/utils_gen.c:32:10: error: 'VK_ERROR_VALIDATION_FAILED' undeclared (first use in this function); did you mean 'VK_ERROR_VALIDATION_FAILED_EXT'?
> libplacebo>    32 |     case VK_ERROR_VALIDATION_FAILED: return "VK_ERROR_VALIDATION_FAILED";
> libplacebo>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
> libplacebo>       |          VK_ERROR_VALIDATION_FAILED_EXT
> ```

Sorry, this is not the first time libplace broke with a vulkan-headers bump, I should have tested it.

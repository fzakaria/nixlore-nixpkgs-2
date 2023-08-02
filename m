From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Wed, 02 Aug 2023 18:06:36 +0000
Message-ID: <121583.c1662711434@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-1662711434
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 02.08.2023 15:44, Mateusz Franik wrote:
> Are there any updates on this?
> 

Sorry for disappearing for so long.

Here's the things done:

1.  `registry-references-list.json` from OpenVSX can be generated 
programmatically using `nix-prefetch-openvsx`.
2.  `registry-references-list.json` from VSCode Marketplace are 
generated manually, but is probably outdated.
3.  All the extensions from `registry-references-list.json` that doesn't 
need special build process can be built.

Todo:

1.  Unite the naming convention. Quite some extension attributes are 
changed to lower case instead of following the "extension publisher" and 
"extension name" from the upstream. I personally think it's a good idea 
to rename them back.
2.  Port all the custom build process to to the new framework. This 
requires a lot of manual work against a moving target (the current 
extension set), and is the main blocker of this PR.
3.  The old VSCode marketplace asset URLs cannot fetch some new 
extensions, and the relevant URLs seem to come with certain filters that 
blocks direct `curl`s. This affects not only this PR and the 
`nix-prefetch-vscode-marketplace` prefetcher, but also the current 
extension set (built with 
`vscode-utils.buildVscodeMarketplaceExtension`).
     We would need to solve this with VSCode-like User Agent, or even 
custom headers. This require inspecting against the VSCode OSS source 
code.
4.  Automate production of the `registry-references-list.json` from the 
current extension set. This requires the hash-conversion builtin 
function (https://github.com/NixOS/nix/pull/7708). With such builtin 
function, we could also convert SHA256 hash fetched from OpenVSX without 
actually downloading the VSIX file and compute the hash.
5.  Simplify the overlay structure. The one in this PR seems 
over-engineered.

> --
> Reply to this email directly, view it on GitHub [1], or unsubscribe
> [2].
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
> 
> Links:
> ------
> [1] 
> https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-1662241041
> [2]
> https://github.com/notifications/unsubscribe-auth/AKQF2M2HUAT2M66WHRV7W3DXTJKSLANCNFSM44AP6DBA

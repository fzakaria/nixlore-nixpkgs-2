From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] go_1_18: Use apple_sdk_11_0.callPackage
Date: Fri, 08 Jul 2022 13:09:16 +0000
Message-ID: <180704.c1178971316@nixpkgs.nixlore.dev>
In-Reply-To: <180704@nixpkgs.nixlore.dev>
References: <180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180704#issuecomment-1178971316
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `callPackages` changes LGTM, though I agree regarding adding a comment to explain why the Darwin `callPackage` is being used. Should the Go-using packages that are marked broken on x86_64-darwin also have that removed in this PR?

> We might need to mark Go packages broken based on the macOS version rather than just the platform and architecture.

Is this possible? I can see needing something like that in the future for DXVK when MoltenVK makes greater use of Metal 3 (and presumably can provide the missing extensions on macOS 13 or newer).

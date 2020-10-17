From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Sat, 17 Oct 2020 13:58:25 +0000
Message-ID: <94049.c710991732@nixpkgs.nixlore.dev>
In-Reply-To: <94049@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#issuecomment-710991732
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of scope for the issue with libplacebo: All projects of KhronosGroup should not have local overrides, as according to my tests they are compatible with each other, as you'd expect since it's the same group that develops all of these tools - (glslang has local overrides).

To improve the situation of all ugly overrides, I think it'd be best to introduce an attribute set such as `KhronosGroupPackages` where it'd have it's own `callPackage` that will insure compatible versions are used in scope.

It should be also worth nagging upstream that their build process is not ideal for downstream package maintainers, considering the fact `spirv-tools` for instance needs to vendor it's libraries, and is uncapable of using distribution's builds directly.

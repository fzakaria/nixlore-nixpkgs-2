From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 01 Feb 2021 13:31:31 +0000
Message-ID: <100655.c770858584@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770858584
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should only be necessary if they have different content (a different `library_path`)

Indeed, they do. Only the 64 bit version of the nvidia drivers has an ICD, and it points to the absolute `/nix/store` path of the library. I first tried just removing the path altogether, leaving only the library name, but that only worked for 64 bit. I then added the absolute container path `/lib64`, copied the file and replaced the 64 with 32. Now it picks the right library for 32 bit Vulkan.

Having finished organizing my repositories, I will next provide instructions for testing. Will do so in a separate comment, to keep things tidy.

From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Wed, 18 May 2022 11:28:33 +0000
Message-ID: <172668.c1129892168@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#issuecomment-1129892168
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is currently not possible to conditionally enable the VBox guest additions (or to be more precise, to conditionally evaluate `boot.kernelPackages.virtualboxGuestAdditions.meta.broken`), because it forms the following cycle:

`guest.enable -(here)-> boot.kernelPackages -(bcachefs)-> boot.supportedFilesystems -(virtualbox)-> guest.enable`

Fixing such circular dependencies seems like a more fundamental issue that I'll consider addressing in an RFC. I suggest we leave this disabled for now, and possibly revisit it whenever the cyclic dependencies are addressed.

From: "MichaelPachec0" <MichaelPachec0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install vmware guest additions on aarch64
Date: Wed, 04 Oct 2023 20:49:46 +0000
Message-ID: <258983.c1747620207@nixpkgs.nixlore.dev>
In-Reply-To: <258983@nixpkgs.nixlore.dev>
References: <258983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258983#issuecomment-1747620207
X-GitHub-Login: MichaelPachec0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you enable headless mode ( ie virtualisation.vmware.guest.headless = true ) this should work, with the caveat is that this will install the headless version of open-vm-tools. AFAICT xf86-input-vmmouse is not supported on aarch64 (there is no other distro that ships a aarch64 package and the configure.ac for it does not reference aarch64). Ill see about sending a PR to fix this case, just need to set an env where i can test this. (where you want xserver installed and you enable virtualization tools).

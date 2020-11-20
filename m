From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers=false and root.hashedPassword is set, yet nixos-install prompts for password:
Date: Fri, 20 Nov 2020 15:40:57 +0000
Message-ID: <95778.c731242645@nixpkgs.nixlore.dev>
In-Reply-To: <95778@nixpkgs.nixlore.dev>
References: <95778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95778#issuecomment-731242645
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying issue is the config iterates over the defined users, and if their shell is marked as a shell, the shell is installed in systemPackages, and the collection of systemPackages is made available at /run/current-system/sw/bin. the "do they want us to set the password?" was determined by "is passwd installed?". `passwd` was only explicitly installed if `mutableUsers = true`, and the correction of the shell marking made it implicitly installed because mkpasswd and nologin are from the same package.

From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Fri, 09 Jun 2023 18:20:22 +0000
Message-ID: <94636.c1584973468@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-1584973468
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth `copyToRoot` doesn't seem to be replacing the functionality of `contents` fully. Unlike `contents`, it doesn't always copy the files but instead sometimes copies just symlinks to them. My use case is to have functioning `sudo` in the image which I cannot convert to `copyToRoot`: https://discourse.nixos.org/t/using-copytoroot-to-add-sudo-to-images-created-by-dockertools

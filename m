From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyd settings can't remap non alpha keys
Date: Thu, 08 Jun 2023 20:46:42 +0000
Message-ID: <236622.c1583319319@nixpkgs.nixlore.dev>
In-Reply-To: <236622@nixpkgs.nixlore.dev>
References: <236622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236622#issuecomment-1583319319
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something strange happens when writing `"=" = "1"`. If you look at the generated `/etc/keyd/default.conf` file, you will see `\==1` but expected is `==1`. This is also related to the nix language. I don't know why it escapes "=" with backslash, I'll try to investigate.

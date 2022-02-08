From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: 3.13 -> 3.14
Date: Tue, 08 Feb 2022 13:08:29 +0000
Message-ID: <158609.c1032589850@nixpkgs.nixlore.dev>
In-Reply-To: <158609@nixpkgs.nixlore.dev>
References: <158609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158609#issuecomment-1032589850
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without mailcap the `mimeview` binary will behave like this:

```session
$ mimeview --no-config -i ~/Downloads/nix-wiki.png 
mimeview: cannot stat `/nix/store/45rx13lkd05dypqi0qr9qg613d7h75cv-mailutils-3.14/etc/cups': No such file or directory
```
and the user has to manually point to a valid mime.types file with the `-f` option.

---

When using mailcap to provide the file and passing the needed configure flag:

```session
$ ./result/bin/mimeview --no-config -i ~/Downloads/nix-wiki.png
/home/nyan/Downloads/nix-wiki.png: image/png
```

From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: 83.4.152->111.3.447
Date: Tue, 24 Nov 2020 02:52:32 +0000
Message-ID: <104653.c732574011@nixpkgs.nixlore.dev>
In-Reply-To: <104653@nixpkgs.nixlore.dev>
References: <104653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104653#issuecomment-732574011
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the download mechanism here isn't the normal kind, where at build time in the build sandbox it uses fetchUrl or one of it's derivatives. It uses the URL at runtime as part of the first run and curls the installer.

This is a pretty standard version bump similar to many before, and since it's running in an FSH environment none of the usual nix guarentees are present. I don't think it's necessary, but a check could be added to the bash runScript if people feel strongly about it.

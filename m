From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Sun, 21 Mar 2021 13:06:34 +0000
Message-ID: <113994.r617011615@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#pullrequestreview-617011615
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I left a few secondary inline comments.

I tried to run this PR in a nixos-rebuild build-vm vm. I set
```
    services.calibre-web.enable = true;
    services.calibre-web.options.calibreLibrary = "/home/alice/tmp/calibre";
    services.calibre-web.user = "alice";
    services.calibre-web.group = "users";
```
and manually copied the output of `calibredb export --all` to the vm at `/home/alice/tmp/calibre`.
When I navigate to 127.0.0.1:8083 calibreweb asks for the location of the db.
So it seems that the setting for the calibre library is ignored.

From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Sat, 27 Mar 2021 11:20:35 +0000
Message-ID: <113994.c808716102@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#issuecomment-808716102
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien 

> and manually copied the output of `calibredb export --all` to the vm at `/home/alice/tmp/calibre`.
> When I navigate to 127.0.0.1:8083 calibreweb asks for the location of the db.
> So it seems that the setting for the calibre library is ignored.

Ok, I've found what was the problem. `calibredb export` does not produce a Calibre database (e.g. there is not `metadata.db` file), it just applies metadata to all the books in the library and stores them at the specified location.

Calibre-Web requires `metadata.db` to be present at the specified path.

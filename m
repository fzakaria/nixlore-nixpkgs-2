From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sushi can't show videos
Date: Tue, 09 Jun 2020 21:42:55 +0000
Message-ID: <89922.c641597901@nixpkgs.nixlore.dev>
In-Reply-To: <89922@nixpkgs.nixlore.dev>
References: <89922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89922#issuecomment-641597901
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of them depend on base so that would be a dependency cycle. Also we would need to move the wrappers into a separate derivation or we would have to rebuild everything.

Alternately, you can set `GST_PLUGIN_SYSTEM_PATH_1_0` environment variable (I believe some NixOS module does that). Not a fan but it should work provided some ABI break does not sneak in.

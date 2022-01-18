From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Tue, 18 Jan 2022 13:07:48 +0000
Message-ID: <140147.c1015395140@nixpkgs.nixlore.dev>
In-Reply-To: <140147@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#issuecomment-1015395140
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason behind the rename? It'll break people's configs, and upstream seems to still use "murmur" all over the place.

Please read the commit message. For reference https://github.com/mumble-voip/mumble/pull/5443#pullrequestreview-854587692

I added the following line allowing you to use the old options at least for NixOS 22.05, but I will remove it in one of the next NixOS releases. I also will document this in the release notes.
```
mkRenamedOptionModule [ "services" "murmur" ] [ "services" "mumble-server" ]
```

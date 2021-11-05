From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Fri, 05 Nov 2021 09:12:37 +0000
Message-ID: <141477.c961734787@nixpkgs.nixlore.dev>
In-Reply-To: <141477@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#issuecomment-961734787
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It just seems to be sugar on top of npm, and nothing more. Currently it just builds the two components independently, and then fixes the paths.

The issue is that they now have a [single `package-lock.json` file in `web/ui`](https://github.com/prometheus/prometheus/blob/v2.31.0/web/ui/package-lock.json) instead of two separate ones in `web/ui/module/codemirror-promql` and `web/ui/react-app/`.

> Should that be any issue? The webui works fine when I tested it :)

At the moment the package doesn't build. But maybe I can try just using that single `package-lock.json` for the two packages.

> Are you available on Matrix for discussing any miscommunication? :)

I'm not and TIL about Matrix. I'll look into signing up. Where can I do that?

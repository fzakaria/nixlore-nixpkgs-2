From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.vercel: it's not using the system Go for Go cloud functions on vercel dev
Date: Wed, 03 Jul 2024 13:32:12 +0000
Message-ID: <165857.c2206088826@nixpkgs.nixlore.dev>
In-Reply-To: <165857@nixpkgs.nixlore.dev>
References: <165857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165857#issuecomment-2206088826
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found out the issue.

`vercel dev` looks for the go version in go.mod to know which go version to get. So the ideal here is to wrap vercel in a FHS environment so it works. Sometimes it's intentional using an older version.

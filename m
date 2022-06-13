From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: Drop python3Minimal
Date: Mon, 13 Jun 2022 18:21:58 +0000
Message-ID: <177541.c1154237364@nixpkgs.nixlore.dev>
In-Reply-To: <177541@nixpkgs.nixlore.dev>
References: <177541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177541#issuecomment-1154237364
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `bootstrapped_pip` was building fine even before this change. The problem was `cacert` explicitly being passed `python3Minimal` and then trying to build `buildcatrust` using this `python3Minimal`, which means `bootstrapped_pip` got built using `python3Minimal`, and that doesn't work on Darwin.

From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Thu, 18 Aug 2022 16:03:27 +0000
Message-ID: <186692.c1219671321@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1219671321
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg

> If that works then It should be fine if I just rebase the PR on top of a more recent commit of master.

That is only a temporary fix. Like I explain above, Godot has an impurity since it is able to discover **new alsa versions** on the system dynamically, even though it was compiled with 1.2.6, it still found `alsa-plugins` 1.2.7 at runtime. It then looked for a function name, and it did not exist. That is the real problem.

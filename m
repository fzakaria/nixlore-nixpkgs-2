From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce `types.anything`
Date: Fri, 04 Sep 2020 14:28:38 +0000
Message-ID: <97119.c687180231@nixpkgs.nixlore.dev>
In-Reply-To: <97119@nixpkgs.nixlore.dev>
References: <97119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97119#issuecomment-687180231
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I don't think the `anything` type is very useful by itself but I would happily use, e.g., `attrsOf anything` instead of `attrs` or `attrsOf unspecified`. That is, when I know the type is an attribute set but not the specific content. I've encountered this mainly when defining `settings`-like options that gets serialized to some hierarchical configuration format. For example the [`programs.taskwarrier.config`](https://github.com/rycee/home-manager/blob/a063b73d5cf2d741f5f873897974d1a4c3e36d3d/modules/programs/taskwarrior.nix#L42-L64) or [`programs.waybar.settings.*.modules`](https://github.com/rycee/home-manager/blob/a063b73d5cf2d741f5f873897974d1a4c3e36d3d/modules/programs/waybar.nix#L121-L135) options in Home Manager.

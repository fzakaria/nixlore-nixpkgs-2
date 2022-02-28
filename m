From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 01:56:31 +0000
Message-ID: <162121.rc815534176@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.3dc0287de026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r815534176
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thumbs/fix.patch b/pkgs/tools/misc/thumbs/fix.patch
> @@ -0,0 +1,17 @@
> [...]
> +--- a/src/swapper.rs
> ++++ b/src/swapper.rs
> +@@ -215,11 +215,10 @@ impl<'a> Swapper<'a> {
> +     };
> +
> +     let pane_command = format!(
> +-        "tmux capture-pane -t {active_pane_id} -p{scroll_params} | tail -n {height} | {dir}/target/release/thumbs -f '%U:%H' -t {tmp} {args}; tmux swap-pane -t {active_pane_id}; {zoom_command} tmux wait-for -S {signal}",
> ++        "tmux capture-pane -t {active_pane_id} -p{scroll_params} | tail -n {height} | @@replace-me@@/thumbs -f '%U:%H' -t {tmp} {args}; tmux swap-pane -t {active_pane_id}; {zoom_command} tmux wait-for -S {signal}",

same here with more informative name such as `bin-dir`

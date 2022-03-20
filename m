From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Sun, 20 Mar 2022 11:11:49 +0000
Message-ID: <164943.rc830599530@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.d193ef8a5726@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.d193ef8a5726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830599530
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -0,0 +1,208 @@
> [...]
> +}
> +
> +impl<T: Clone + Eq + Hash> NonRepeatingQueue<T> {
> +    fn push_back(&mut self, value: T) -> bool {
> +        if self.seen.contains(&value) {
> +            false
> +        } else {
> +            self.seen.insert(value.clone()); // TODO: Is cloning dumb?

The release build probably optimizes it out anyway. Rust is fast.

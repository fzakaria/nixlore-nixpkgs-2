From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09: Unexpected change in behaviour of wpa_supplicant
Date: Tue, 03 Nov 2020 16:17:50 +0000
Message-ID: <102457.c721229422@nixpkgs.nixlore.dev>
In-Reply-To: <102457@nixpkgs.nixlore.dev>
References: <102457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102457#issuecomment-721229422
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chipping in my two cents of understanding on why the changed behavior is useful: if your expected behavior were the case, `wpa_cli` would not work as the `ctrl_interface` information is not present in your hand-crafted `wpa_supplicant.conf`. So setting `userControlled` to `true` really requires a nix-created `wpa_supplicant.conf`. If you never use `wpa_cli` however you don't notice it (which is how I ran into this problem in the first place).

In any case, the important part is that this change in behavior should technically be documented, if I understand correctly. I am not familiar enough with nixos practices regarding this. Is the change significant enough to be included in the "backwards incompatible changes" section of the release notes? Who do we ask to determine this? And if so, can we include changes to the release notes even after 20.09 was released? Another question, are there any guidelines w.r.t. breaking behavior in the contributing how to guide? Because if so, I missed it. If not, maybe a section should be added on breaking behavior...? Do we discuss this on the forum or should we make an issue on nixpkgs?

As a final more on-topic idea, it _is_ bit fishy that the only way to figure out if a `wpa_supplicant.conf` is being generated is to read the nix code. To improve this, we could add a "prevent generating config file" flag, which ensure your nixos installation fails if you have a) enabled the "prevent generating config file" flag and b) enabled any options that would normally cause a config file to be generated. That way we give users who do not want a config file an option to be alerted when they're about to shadow their own config file. People who don't use the config file can ignore that option and turn things on and off as they please. Not sure if it is very nix-like, but it would prevent vague issues like these in the future.

From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add extraConfig
Date: Tue, 10 Aug 2021 22:33:56 +0000
Message-ID: <133318.r726898969@nixpkgs.nixlore.dev>
In-Reply-To: <133318@nixpkgs.nixlore.dev>
References: <133318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133318#pullrequestreview-726898969
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this change may seem as an improvement, I cannot approve it, as it doesn't fix the underlying problem of PAM in NixOS. The way PAM processes entries specified in its configuration files is inherently dependent on the order in which they are specified. For instance, you always want password verification to happen before 2FA checks. The quick hotfix would be to add hooks to add PAM entries in between whatever is already specified in NixOS (or between categories of authentication methods, such as password, 2FA, ...). The proper way to do this would be to use the module system to generate PAM configuration, such as done in #105319 or #105098. Unfortunately, I don't have the time nor the mental bandwidth to take on such a big project right now, but I'll get to it beginning of next year.

Besides, another way of doing what this PR does is to to something like `environment.etc."pam.d/system".source = lib.mkAfter "password my_pam_module.so";`. Introducing this change would make it even harder to migrate from whatever is already in place to what the two PRs I linked above propose.

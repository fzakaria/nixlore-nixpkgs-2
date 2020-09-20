From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add options to configure idmapd.conf
Date: Sun, 20 Sep 2020 15:34:40 +0000
Message-ID: <97616.c695800558@nixpkgs.nixlore.dev>
In-Reply-To: <97616@nixpkgs.nixlore.dev>
References: <97616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97616#issuecomment-695800558
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I did a double-check on `man idmapd.conf`, and it looks like `Method` and `GSS-Methods` are actually separate, but related.  `GSS-Methods` defaults to the value of `Method`.  Also, the default value of `Method` is already `nsswitch`, so removing it in my configuration had no effect.  On that note, we may consider removing `Method = "nsswitch"`, as that is already the default.  Regardless, your RFC 42 solution should work, even without the ability to remove values.

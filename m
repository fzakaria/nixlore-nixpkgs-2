From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Mon, 27 Jun 2022 00:04:02 +0000
Message-ID: <172009.rc906890526@nixpkgs.nixlore.dev>
In-Reply-To: <172009.patch.0852773662d6@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.patch.0852773662d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r906890526
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb-4.0-glibc-2.34.patch b/pkgs/servers/nosql/mongodb/mongodb-4.0-glibc-2.34.patch
> @@ -0,0 +1,14 @@
> [...]
> +@@ -103,10 +103,7 @@ private:
> +     //   .                     N   Y :      4,344 |  13,048 |     7,352
> +     //   .                     Y   Y :      4,424 |  13,672 |     8,392
> +     //   ( https://jira.mongodb.org/secure/attachment/233569/233569_stacktrace-writeup.txt )
> +-    static constexpr std::size_t kMongoMinSignalStackSize = std::size_t{64} << 10;
> +-
> +-    static constexpr std::size_t kStackSize =
> +-        std::max(kMongoMinSignalStackSize, std::size_t{MINSIGSTKSZ});

Do you prefer this upstream patch: https://github.com/mongodb/mongo/commit/ef08d0dbc99db8c4620512e92bfb3154282eb5d3 (just add .patch after url)

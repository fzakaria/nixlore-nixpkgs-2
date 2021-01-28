From: "AndrewGMorgan" <AndrewGMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Thu, 28 Jan 2021 04:00:10 +0000
Message-ID: <108228.c768783482@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-768783482
X-GitHub-Login: AndrewGMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I misunderstood? If you want to load the capabilities from a text string and not from the file-capabilities of the file itself:

   cap_t working = cap_from_text("...");

That is, cap_t is libcap's abstraction for a capability set and you are trying to import them from somewhere. There is also a portable binary format cap_copy_ext()/cap_copy_int(). However, there haven't been many users of this - the draft 1e spec intended it for things like tar and cpio to use.

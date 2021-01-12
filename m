From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soldat-unstable: init at unstable-2020-11-26; gamenetworkingsockets: init at 1.2.0
Date: Tue, 12 Jan 2021 13:21:10 +0000
Message-ID: <108436.c758650797@nixpkgs.nixlore.dev>
In-Reply-To: <108436@nixpkgs.nixlore.dev>
References: <108436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108436#issuecomment-758650797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> e.g. your bot (‽) added the same comment as earlier, even though @sternenseemann already said that the nit is irrelevant.

I am not a bot. I have several humans that can prove that I made out of flesh. Jokes aside.

I read through the diff and thought the second time that this is still not quite right.

Generally variables which contain commands use '' because they can easily be multiline even if they only contain one command. Additionally some extra escaping is required here because of that. I think that adds the false intention that $TMP maybe shouldn't be evaluated at that point and only at runtime. I try to not nit about older packages to much when they just change one line or do a simple version update but for new packages or packages with bigger changes we should focus on making them clean and use hooks and variables when available. Especially for new packages we should really think how to make them clean, short and simple to easily maintain them in the future, make updates easy and don't hinder treewide changes with unusual syntaxes or escapes.

> We shouldn’t force stylistic nitpicks onto maintainers that know what they are doing.

We already enforce a pretty great list of stylistics and probably some of them are nitpicks but so far I don't think I have seen one that is literally useless.

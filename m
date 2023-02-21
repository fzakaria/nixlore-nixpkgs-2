From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: remove vim-addon-manager support
Date: Tue, 21 Feb 2023 23:43:12 +0000
Message-ID: <179039.c1439233839@nixpkgs.nixlore.dev>
In-Reply-To: <179039@nixpkgs.nixlore.dev>
References: <179039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179039#issuecomment-1439233839
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: I recently updated vim-addon-manager to allow loading plugin/*.lua code at runtime after startup. Works great :) VAM is simple. It allows defining a function where plugins are found. And it allows giving plugins a name. So you can install by name or by github:name/foo  and you can use VAMActivate at any time startup or lazily after having started up. The only problem is that it doesn't install in parallel.
I can keep private matches.
VAM despite having been influenced by nix it never took off.

But the questions are somewhat different I have. What's the best way to manage Vim on windows without Nix :-)

The reason why VAM was cool in the past was allowing to activate stuff as needed at runtime.
So if you had bad written time consuming plugins they only slowed startup down when you needed them.

And that feature still works and also works with neovim and lua files now.

But what plugins are that slow today and still in use ?

So what's the minimal plugin manager ? Why use one at all ? Why not just set runtimepath and be done then?

What I enjoyed was being able to install by name without having to lookup url cause VAM gets vim-pi which translates names to known github urls (which is biased maybe hard to maintain)

Whats left eventually is mappings. Activate plugins and mappings only when you need.

So the only main use case which is left is like activating vim-addon-sql to run sql queries but had autoload UI
so it was more about the completion overwrite. 

Back to you: Do you have use cases for loading plugins at runtime ?

I will / can keep vam as private patch. Don't worry about me.

Now I have tons of small plugins where I use VAM to activate the others.
because there is lack of alterantives. like cmp-tsserver activates my-cmp-mappings.

So I use it as modular sharable vimrc snippets today I can activate by name at runtime.
But its me only and somewhat personal.

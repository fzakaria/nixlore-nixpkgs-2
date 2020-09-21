From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: init at 0.5.0
Date: Mon, 21 Sep 2020 22:25:40 +0000
Message-ID: <97245.c696411454@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245#issuecomment-696411454
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ I took a look at the implementation of `fetch-mix-deps` you're using. Given the amount of work that's gone into solving this problem ([here](https://gitlab.com/transumption/mix-to-nix) and [here](https://gitlab.com/manveru/mixnix)) my gut feeling is that `fetch-mix-deps` isn't going to be pure enough to make it into `nixpkgs`. I completely agree building from source, especially building from source with a version of elixir that matches that in `nixpkgs`, would be a far better solution. As it stands right now there just isn't a good reproducible way to fetch elixir dependencies with `nix` to make that happen.

That said I think a good compromise would be to fork the `elixir-ls` repo, and generate releases for the language server using the same version of elixir that is currently in the store. Others feel free to voice your opinions on that though, I'm far from an expert on `nix` and maybe there is a better solution I'm not seeing

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: replace environmentFile with environmentFiles
Date: Sun, 19 Jun 2022 19:03:50 +0000
Message-ID: <178202.c1159793622@nixpkgs.nixlore.dev>
In-Reply-To: <178202@nixpkgs.nixlore.dev>
References: <178202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178202#issuecomment-1159793622
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That option can only be used with a single file, right? 

Correct.

> Perhaps we could add a feature to merge multiple password files into one to pass to ext_password_backend. 

It's shouldn't be too hard to write a patch for this: the code is strangely simple. It's just a matter of extending the `ext_password_file_data->path` to an array and iterating over the paths when looking for the password.

> I think I could implement that feature within my config if you don't think it belongs in this module.

To be honest, I've mixed feeling about this. Making the secrets composable is a good thing, on the other hand, though, `environmentFile` is a de-facto standard option in NixOS modules: there are 25 modules with this option vs 3 with `environmentFiles`.

I would try with the patch approach if it's not too much of a burden.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Tue, 16 May 2023 13:01:37 +0000
Message-ID: <230196.c1549620333@nixpkgs.nixlore.dev>
In-Reply-To: <230196@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#issuecomment-1549620333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier I am not sure we want to use `unique_by(.id)`, see the example from jq's website:

https://jqplay.org/jq?q=unique_by(.foo)&j=%5B%7B%22foo%22%3A%201%2C%20%22bar%22%3A%202%7D%2C%20%7B%22foo%22%3A%201%2C%20%22bar%22%3A%203%7D%2C%20%7B%22foo%22%3A%204%2C%20%22bar%22%3A%205%7D%5D

It can't really differentiate (in our case) between the array object that was created by the Nix configuration, vs the object that was further expanded by Syncthing. I think we want to be sure that the folder / device we add via the API have the same other attributes as those of the Nix configuration.

This adds up to the readability advantage I find in the current script: The difference between `curl -X` argument `PUT` vs `POST` for `/rest/config/{device,folder}s` is documented in syncthing's website and it comes handy specifically for our case. Plus, perhaps in the future we can add more options to the service so that even the folders could be `PATCH`ed if chosen by the user. Same goes for the other `options`, `ldap` and `gui` settings - to allow a mixture of imperative and declarative behavior for these settings as well.

If you find some sophisticated way of performing this logic via jq, I'd be willing to review it, but personally it proved to be much harder then it seemed to me, especially in comparison to the solution currently implemented.

From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Wed, 24 Aug 2022 13:09:26 +0000
Message-ID: <186917.c1225704627@nixpkgs.nixlore.dev>
In-Reply-To: <186917@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#issuecomment-1225704627
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleeyv The high memory usage is definitely something that should be noted, maybe in the description of the `model` option. As an alternative for people with less memory, we could also additionally package the small models for languages for which Vosk provides high-quality (but large in size and memory consumption) models. I currently only packaged the large models for those languages. The NixOS integration test currently uses a small model for (among others) that reason, because I could not get it to work with less than 8 GiB of memory, which is more than any other currently existing test in nixpkgs uses.

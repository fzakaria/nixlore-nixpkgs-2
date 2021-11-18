From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Thu, 18 Nov 2021 09:52:21 +0000
Message-ID: <129503.c972706534@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-972706534
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't agree that PGO profiles are on the same level as PNGs (the compiler uses them to make decisions!):

A. it only influences compiler decisions insofar as *how* to achieve the task, not *what* task. (The end result will do the same thing but with different performance characteristics)
B. it's inherently non-reproducible; the data depends on the behaviour of a *running* system as well as the regular sources. Mozilla's data isn't reproducible in any way either.
C. it's hard to generate this ourselves (needs a representative set of websites and tasks to perform while profiling and representative hardware)

Things to clear up on this:

* Does/could Mozilla (or another trusted entity) generate PGO data for multiple rust versions? We can't be the only ones building a stable distro that needs PGO data for older rust versions.
* How much overhead is it to keep rust up do date in stable and is it something that might need to happen anyways?
* How does Mozilla generate their PGO profiles?
* If generating our own PGO data in a drv isn't possible, couldn't we generate PGO data impurely and add it as a hashed BLOB?

On the topic of generating PGO data: Wouldn't it require a two-staged build where the regular, unoptimised Firefox is used for profiling and then a new optimised one is built with that data?

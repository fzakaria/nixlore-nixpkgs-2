From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Thu, 25 Mar 2021 15:54:33 +0000
Message-ID: <117512.c806992002@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-806992002
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Is there a big downside to turning on thread-local storage?

There should not be, but this functionality is not well tested. Without it, igraph will not be thread-safe. If used from multiple threads, things are pretty much guaranteed to break. With it, some functions that depend on external libraries will still not be thread safe (in particular anything that uses an external ARPACK won't, and anything that uses GLPK depends on how GLPK was built).

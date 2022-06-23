From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Improve caching for multiLayered docker builds
Date: Thu, 23 Jun 2022 18:45:54 +0000
Message-ID: <178497.c1164750848@nixpkgs.nixlore.dev>
In-Reply-To: <178497@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497#issuecomment-1164750848
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this makes a big difference in the size of upload when making repeated changes and pushing those changes out as a container. In my use case a typical single line change and commit would result in a 1GB layer upload, because the built binary for my repo was being smushed in with 50 other dependencies.

By smushing, I suppose you mean that we are doing the smushing, not the docker commands?

The store path to layers strategy is somewhat contentious, and the current implementation is fragile. Work has been done to make it pluggable, but the author did not manage to complete it (https://github.com/NixOS/nixpkgs/pull/122608).
We've inherited this jq mess and I honestly don't have the time or energy to reverse engineer it for the purpose of reviewing a solution that adds to this tech debt. (and I'm sorry for that) We need to move to something like #122608's python port (but perhaps not the added features just yet).

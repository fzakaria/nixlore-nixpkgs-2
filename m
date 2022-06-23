From: "joshuajbennett" <joshuajbennett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Improve caching for multiLayered docker builds
Date: Thu, 23 Jun 2022 20:32:47 +0000
Message-ID: <178497.c1164847337@nixpkgs.nixlore.dev>
In-Reply-To: <178497@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497#issuecomment-1164847337
X-GitHub-Login: joshuajbennett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> By smushing, I suppose you mean that we are doing the smushing, not the docker commands?
> 
Correct - we are picking store paths to smush into docker layers. Previously smushing all of the remaining store paths into the last docker layer, now smushing into the next to last docker layer and reserving the final docker layer for the "least popular store path", which can often be the frequently changing application binary if you set things up properly.

From: "joshuajbennett" <joshuajbennett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Improve caching for multiLayered docker builds
Date: Thu, 23 Jun 2022 02:45:37 +0000
Message-ID: <178497.c1163862295@nixpkgs.nixlore.dev>
In-Reply-To: <178497@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497#issuecomment-1163862295
X-GitHub-Login: joshuajbennett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There aren’t any runtime performance improvements or changes to the total size of the container image, but this makes a big difference in the size of upload when making repeated changes and pushing those changes out as a container. In my use case a typical single line change and commit would result in a 1GB layer upload, because the built binary for my repo was being smushed in with 50 other dependencies. 

The popularity sorting function always puts my frequently changing binary at the bottom of the list because it is the top level derivation, everything else is a downstream dependency. So by isolating the final layer like this I can make one line changes and push out a new container with a 70MB layer upload. The smushed 1GB layer is now successfully being cached and does not change from commit to commit.

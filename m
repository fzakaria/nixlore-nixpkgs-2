From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:49:01 +0000
Message-ID: <240498.r1533850679@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#pullrequestreview-1533850679
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR is marked as draft, but I was requested to review, so leaving a few comments here.

Overall, I like the idea of reducing closure sizes but these changes do introduce a substantial amount of new code and additional complexity. I feel obligated to raise the question of whether this additional complexity is worth it. Reducing the pytorch closure size from 9.7G -> 8.4G is nice, but there's a lot of new code to maintain here.

A few general thoughts, poorly organized:
* `find_outputs` has far more code than I initially expected based on the functionality described in the README (Huge thanks for including a README btw!!). Could `find_outputs` be simplified -- possibly into a single script?
* Is `find_outputs` necessary? Why not have each redist package offer all outputs, with logic to copy things into place. Some of these output directories would end up empty, but that doesn't seem problematic.

Perhaps I'm missing something?

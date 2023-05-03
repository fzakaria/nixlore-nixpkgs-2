From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfpc
Date: Wed, 03 May 2023 07:47:34 +0000
Message-ID: <229616.c1532590306@nixpkgs.nixlore.dev>
In-Reply-To: <229616@nixpkgs.nixlore.dev>
References: <229616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229616#issuecomment-1532590306
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to bisect this with
~~~
git bisect start 72e8332e0c0f6a5f44545199261a6352efe55f0b da45bf6ec7bbcc5d1e14d3795c025199f28e0de0
git bisect run nix build .#pdfpc
~~~
at cc5ea7ea894d00f725ea182e7376d0ebda6f461f nix started to download ~4GB of derivations and I aborted the process. The `git bisect log` is
~~~
# bad: [72e8332e0c0f6a5f44545199261a6352efe55f0b] xemu: 0.7.85 -> 0.7.87
# good: [da45bf6ec7bbcc5d1e14d3795c025199f28e0de0] Merge pull request #229153 from KaiHa/pr-liier-remove-myself
git bisect start '72e8332e0c0f6a5f44545199261a6352efe55f0b' 'da45bf6ec7bbcc5d1e14d3795c025199f28e0de0'
# bad: [8663481786dc8edb406b9a75191b53fbc770dc03] Merge #228476: staging-next 2023-04-27
git bisect bad 8663481786dc8edb406b9a75191b53fbc770dc03
# good: [8953f5bf6a31c1a5fd6c0f694f208f51008fb7a2] Merge pull request #229233 from mahmoudk1000/master
git bisect good 8953f5bf6a31c1a5fd6c0f694f208f51008fb7a2
~~~

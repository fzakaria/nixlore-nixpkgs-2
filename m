From: "refnil" <refnil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Thu, 19 Nov 2020 19:47:48 +0000
Message-ID: <101447.c730597745@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-730597745
X-GitHub-Login: refnil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @omasanori 
I've been trying to make some progress on this merge request today. First, I had to rebase on a commit after 734c7444071243ba157fef71a880ed1b072abf11 since it fix a hanging problem in `pymzq` test.
Then, I had to put back the line `echo '# do nothing' >  src/bin/sage-env-config` to make sage compile at all. I saw you removed it in one of your commit. Is it because you intend the patch all the places that could call this file? Anyway, it was simpler to just create the file like before.

Then, I had to add link to python3 inside the `sage-with-env` derivation since sage now expect `$SAGE_LOCAL/bin/python3` to exist. Again, I don't know if we'd patch sage or add a link to python there. 
You can see the line [there](https://github.com/refnil/nixpkgs/blob/d6b8bca5f808e4636805ff09becaacd6b0096c0b/pkgs/applications/science/math/sage/sage-with-env.nix#L133) on my repo.

After that, it looked like `sagelib` did all of its cytonization. I could not get further however. Sage itself and the tests would't run.
I've attached the log of trying to run the test. The line `ModuleNotFoundError: No module named 'Cython'` made me think that it could be a problem with `cython` dynamic linking. I tried poking around adding `cython` dependencies here and there but it did not prove useful yet.
[sage-problem.txt](https://github.com/NixOS/nixpkgs/files/5569274/sage-problem.txt)

You can find my branch [there](https://github.com/refnil/nixpkgs/pull/3).

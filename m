From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some node packages broken with `npm ERR! Maximum call stack size exceeded`
Date: Fri, 09 Oct 2020 15:49:58 +0000
Message-ID: <100077.c706259390@nixpkgs.nixlore.dev>
In-Reply-To: <100077@nixpkgs.nixlore.dev>
References: <100077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100077#issuecomment-706259390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only a regular update remains from the PR now so I would expect it to be caused by some change in NPM or missed failure during node2nix execution.

See also the debug.log:
```
0 info it worked if it ends with ok
1 verbose cli [
1 verbose cli   '/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/bin/node',
1 verbose cli   '/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/bin/npm',
1 verbose cli   '--offline',
1 verbose cli   '--nodedir=/nix/store/zqkl3wh1whmi6c6sl7hlwpwk5nlyfwr7-node-sources',
1 verbose cli   '--production',
1 verbose cli   'install'
1 verbose cli ]
2 info using npm@6.14.6
3 info using node@v12.18.4
4 verbose npm-session 4899ebfe94a1da23
5 silly install runPreinstallTopLevelLifecycles
6 silly preinstall rust-analyzer@0.4.0-dev
7 info lifecycle rust-analyzer@0.4.0-dev~preinstall: rust-analyzer@0.4.0-dev
8 silly install loadCurrentTree
9 silly install readLocalPackageData
10 timing stage:loadCurrentTree Completed in 572ms
11 silly install loadIdealTree
12 silly install cloneCurrentTreeToIdealTree
13 timing stage:loadIdealTree:cloneCurrentTree Completed in 3ms
14 silly install loadShrinkwrap
15 timing stage:loadIdealTree:loadShrinkwrap Completed in 234ms
16 silly install loadAllDepsIntoIdealTree
17 silly fetchPackageMetaData error for es-abstract@1.18.0-next.1 request to https://registry.npmjs.org/es-abstract failed: cache mode is 'only-if-cached' but no cached response available.
18 verbose stack RangeError: Maximum call stack size exceeded
18 verbose stack     at RegExp.test (<anonymous>)
18 verbose stack     at isDepOptional (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:425:27)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:441:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
18 verbose stack     at failedDependency (/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/lib/node_modules/npm/lib/install/deps.js:457:9)
19 verbose cwd /nix/store/4c16im9hbl792il9jxbwgwjd1dx7jggg-node_rust-analyzer-0.4.0-dev/lib/node_modules/rust-analyzer
20 verbose Linux 5.4.0-48-generic
21 verbose argv "/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/bin/node" "/nix/store/2w6ilfh7zmbz9zqvphgxinmbn3wdqa1b-nodejs-12.18.4/bin/npm" "--offline" "--nodedir=/nix/store/zqkl3wh1whmi6c6sl7hlwpwk5nlyfwr7-node-sources" "--production" "install"
22 verbose node v12.18.4
23 verbose npm  v6.14.6
24 error Maximum call stack size exceeded
25 verbose exit [ 1, true ]
```
Could you try to regenerate the node files?

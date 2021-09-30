From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `yarn2nix` and `peerDependencies`
Date: Thu, 30 Sep 2021 21:39:20 +0000
Message-ID: <140088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140088
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a Node.js package has `peerDependencies` in its `package.json`, `yarn2nix` doesn't install these dependencies when building the package. These should be installed during the package build process. For example, imagine you're designing a React library that exports some bespoke React components. It's typical in this case to list "react" and "react-dom" as `peerDependencies`, meaning that they'll be installed for local development and testing (and for things like Storybook.js), but not in the published package, as `peerDependencies` are supposed to be installed by the downstream consumer of the package.

Therefore, according to my understanding, `yarn2nix` should be installing `peerDependencies` prior to the `buildPhase`, in case the user overrides the default `buildPhase`, or adds a `postBuild` step that runs, e.g., `yarn --offline build`. As it stands, such phases will break due to the missing dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140088

From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Plover plugins
Date: Tue, 02 Jun 2020 05:05:22 +0000
Message-ID: <89341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89341
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Summary

Plover, the open source stenography software, has a number of plugins that help extend it and make it even more useful.

Typically, when you install plover, the `plover-plugin-manager` plugin is going to be installed with it. This is not the case, and my efforts to override plover with it as a dependency have had me failing to even build it using Nix due to a number of vague errors.

# Implementation options

  1. Package `plover-plugin-manager` and add it as a dependency to Plover and go on with your day, letting Plover manage its own plugins imperatively. I'm not entirely certain just adding plugins as dependencies works, as I'm yet to be able to get a Python package to build with `plover.dev` as a dependency.
  2. Package all Plover plugins and add something like `ploverWithPlugins` for a working Plover installation with a set of plugins installed.

# Notable issues

  1. It looks like in a PR a bit back Plover moved out of the python packages set based on nothing depending on it as a library. That situation has changed, and plover plugins use Plover as a dependency.
  2. I've been completely unable to get `plover-plugin-manager` to build or install, even from wheel and most of the issues seem to center around having `plover.dev` as a propagatedBuildInput.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89341

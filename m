From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eclipse derivations are not properly isolated in their plugin selection
Date: Tue, 19 Oct 2021 09:27:47 +0000
Message-ID: <142190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142190
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `eclipseWithPlugins` mechanism, it is possible to install multiple instances of eclipse, each with a different set of plugins. Unfortunately instances with the product id and version [share the same configuration area](https://github.com/jerith666/nixpkgs/blob/1f4b61279f4a721b0c223c398bce35b461cb11b5/pkgs/applications/editors/eclipse/build-eclipse.nix#L46). This is a problem in general because it makes sense that a user would want instances of Eclipse to remain isolated from one another, and in particular because of the configuration located at `/org.eclipse.equinox.simpleconfigurator/bundles.info` which tracks which bundles Eclipse should be run with.

This can cause one derivation of Eclipse to launch with the plugins configured by another derivation! I believe launching with --clean will work around this, but it's slow and awkward.

I believe the simplest and safest solution is to set the config directory to something based on the input hash of the `eclipseWithPlugins` wrapper.

@bjornfor 
@stumoss 
@romildo 
@rycee 
@jerith666

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142190

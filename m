From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Documentation: Add UML diagrams
Date: Tue, 20 Sep 2022 11:10:56 +0000
Message-ID: <192058.rc975214402@nixpkgs.nixlore.dev>
In-Reply-To: <192058.patch.84bff12f55ae@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev> <192058.patch.84bff12f55ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058#discussion_r975214402
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -120,3 +120,34 @@ Additional syntax extensions are available, though not all extensions can be use
> [...]
> +
> +```
> +nix run nixpkgs#plantuml path/to/diagram.plantuml
> +```
> +
> +[plantuml website]: https://plantuml.com/
> +[plantuml web interface website]: https://www.plantuml.com/plantuml/
> +[planttext website]: https://planttext.com/

- you can use implicit reference links for better readability and easier maintainance
- link to source files for easier disovery
- put reference links close to where they are used
- GitHub calls it "pull request", therefore so do we
- use short sentences where possible
- it seems, the Nixpkgs manual does not document flake-based workflows. let's keep it consistent then.
- since there is no automatic process, we need a note that it has to be taken care of manually.
- present command line examples such that it is absolutely clear how to change them to actually work, or in a way that no change is neccessary
````suggestion
The diagrams in this manual are generated using [Plantuml].
Their sources are available in [`/doc/diagrams`][diagrams].

Currently there is no automated process to render images from those sources and include them in the manual.
Therefore, rendered images have to be added and updated by hand.

When making a pull request to change a diagram, to ease review, please provide a link to a rendering of the updated diagram in the pull request description.
Generate a link with the [Plantuml web interface] or [Planttext].

[diagrams]: https://github.com/NixOS/nixpkgs/tree/master/doc/diagrams
[Plantuml]: https://plantuml.com/
[Plantuml web interface]: https://www.plantuml.com/plantuml/
[Planttext]: https://planttext.com/

To render diagrams locally, run the following command in your copy of the `nixpkgs` Git repository:

```shell
nix-shell '<nixpkgs>' --pure -p plantuml --run "plantuml doc/diagrams/*.plantuml"
```
````

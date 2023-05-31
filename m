From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] build-support/gradle: init
Date: Wed, 31 May 2023 18:05:49 +0000
Message-ID: <235058.c1570682023@nixpkgs.nixlore.dev>
In-Reply-To: <235058@nixpkgs.nixlore.dev>
References: <235058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235058#issuecomment-1570682023
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> latest.integration is not SNAPSHOT and it may break the package

latest.integration resolves to latest release or snapshot, I don't think it's very likely for the build to break when using a newer release vs older snapshot. However, I forgot about versions like `1.0.0-SNAPSHOT` and only accounted for `-SNAPSHOT` (which fetches the latest snapshot in general). This indeed requires more complex logic.

> This is the difference between gradle and other package manager: it's awful and the lockfile doesn't always work

Which is why I think the logical next step is a custom lockfile format, unless [this plugin](https://github.com/nebula-plugins/gradle-dependency-lock-plugin/) has better lockfiles. Right now a maven repo gets constructed from the gradle cache, which doesn't always match the actual maven repo structure as gradle keeps some state internally. By hijacking dependency resolution, it's possible to detect snapshots and dynamic versions, write their resolved version to a custom-format lockfile in `deps.update`, and then override the used version to use the locked version in `deps`.

Additionally, as I mentioned above, it isn't guaranteed Gradle will fetch dependencies from the same repo if two repos have the dependency. Different repos actually use different .pom formats (i.e. they host more or less metadata, they have different xmls, etc), which may cause the hash to change. In conclusion from this discussion and my personal experience:

- The existing perl script is insufficient for some cases. The construction of the maven repo must be more involved.
- For dependencies hosted in more than one of the repos used by the project, the exact URL must be specified in the lockfile. Before running the additional resolving steps, the dependency must be fetched into a local repo to prevent gradle from fetching it in a non-deterministic way.
- Additionally, this must also happen for snapshots. Despite the version being called `SNAPSHOT`, it's possible for multiple snapshots to be published. The exact snapshot version should be recorded. If all else fails, just override it to use the closest release version.
- For dynamic dependencies, lockfiles are supposed to pin the used version. But maintainers of existing projects complained about lockfiles being too bulky, which is why not recording static versions makes sense.
- Another want is to support lockfiles for multiple architectures by repeatedly resolving dependencies for each target platform - this increases the size of deps derivation output, but reduces the maintainer overhead as only one hash needs to be calculated. This makes sense, but it's once again impossible with plain Gradle lockfiles.
- It's possible to make the lockfile store the deps' hash, removing the need for maintainers to update two values. This gives more flexibility in what to store in the lockfile.

When I come up with a solution for this, I will update this PR. I think it's possible to do it in just the Gradle DSL, but maybe a Gradle plugin will be required. Looking at Gradle's binary metadata cache is another option, but it's quite fragile as it would have to be updated for each Gradle version.

From: "karakunai" <karakunai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: playwright test
Date: Sun, 26 Mar 2023 19:04:04 +0000
Message-ID: <217693.c1484188595@nixpkgs.nixlore.dev>
In-Reply-To: <217693@nixpkgs.nixlore.dev>
References: <217693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217693#issuecomment-1484188595
X-GitHub-Login: karakunai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, I've been looking for a solution myself as well and thanks to the experiments done by @voidus and @ludiosarchive , I've managed to get something that one might would call as a working setup although it's far from ideal. Here's how:

1. Install playwright outside Nix, and skip the browser installations.
2. Build the derivations for the browsers like how it's done [here](https://github.com/voidus/nix-playwright-poc) and [here](https://github.com/ludiosarchive/nixos-playwright).
3. Symlink each browser derivations built to `~/.cache/ms-playwright/{browser_name}-{revision_number}/{chrome-linux | firefox | minibrowser-{gtk | wpe}}`.
4. Define `PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS` variable.
5. Run playwright.

Now, to the caveats:
1. The distributed binaries for chrome will refuse to work outside of the headless mode, but since they are mostly patching webkit and firefox, you may use the ones available from `nixpkgs` (e.g `ungoogled-chromium`), and then link the path through an environment variable which will be loaded from the `playwright.config.ts`. Something like this:
    ```ts
    projects: [
        {
            name: "chromium",
            use: {
                ...devices["Desktop Chrome"],
                launchOptions: {
                    executablePath: process.env.YOUR_VARIABLE_HERE,
                },
            },
        },
    ],
    ```

2. We have to link chromium to the `~/.cache/ms-playwright/chromium-{browser_revision}` still since the settings above will only apply to the projects only, and the playwright's inspector would not recognize these so it'll check for the browser on the cache folder. **Or, you may as well ignore point 1, and do this instead with the available chromium from nixpkgs**.

3. Replacing firefox and webkit with the ones available from `nixpkgs` [would never work](https://github.com/microsoft/playwright/issues/5872), hence the idea of using the ones they have and build the derivations on the premises to match the current `playwright` version installed.

4. Webkit still looks for some dependencies despite the [effort](https://github.com/ludiosarchive/nixos-playwright).

I might be able to put up some examples, but I'm still new to Nix myself, it might would take some days (promise).

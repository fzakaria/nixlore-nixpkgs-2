From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 12 Sep 2022 03:55:43 +0000
Message-ID: <186697.c1243187221@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1243187221
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In version 1.0.38, function `toolsPath` and `dartCommand` in `bin/quarto.js` does not provide method to override `nodePackages.sass` via environment variable `QUARTO_DART_SASS`.

toolsPath
```
function toolsPath(binary2) {
    return join3(quartoConfig.toolsPath(), binary2);
} 
```
dartCommand
```
async function dartCommand(args) {
    const command = Deno.build.os === "windows" ? "sass.bat" : "sass";
    const sass = toolsPath(join3("dart-sass", command));
    const cmd = [
        sass,
        ...args,
    ];
    const result = await execProcess({
        cmd,
        stdout: "piped",
        stderr: "piped"
    });
    if (result.success) {
        if (result.stderr) {
            info(result.stderr);
        }
        return result.stdout;
    } else {
        const errLines = lines(result.stderr || "");
        const errMsg = errLines.slice(0, errLines.length - 2).join("\n");
        throw new Error("Theme file compilation failed:\n\n" + errMsg);
    }
}
```
However in newer version 1.1.189, function `toolsPath` and `dartCommand` in `bin/quarto.js` does provide method to override `nodePackages.sass` via `QUARTO_DART_SASS`. Specifically, `QUARTO_DART_SASS` is provided for `nodePackages.sass` in function `dartCommand` because `join3("dart-sass", command)` resolves to `"dart-sass/sass"` which cannot become a name of an environment variable. (`QUARTO_DART/SASS` can't be used for an environment variable's name.)

toolsPath
```
function toolsPath(binary2) {
    const displayWarning = ()=>{
        warnOnce(`Specified ${binaryEnvKey} does not exist, using built in ${binary2}`);
    };
    const binaryEnvKey = `QUARTO_${binary2.toUpperCase()}`;
    const binaryPath = Deno.env.get(binaryEnvKey);
    if (binaryPath) {
        if (!existsSync(binaryPath)) {
            displayWarning();
        } else {
            if (Deno.statSync(binaryPath).isFile) {
                return binaryPath;
            } else {
                const fullPath = join3(binaryPath, binary2);
                if (!existsSync(fullPath)) {
                    displayWarning();
                } else {
                    return fullPath;
                }
            }
        }
    }
    console.log(join3(quartoConfig.toolsPath(), binary2));
    return join3(quartoConfig.toolsPath(), binary2);
}
```
dartCommand
```
async function dartCommand(args) {
    console.log('Suwon dartCommand');
    const resolvePath = ()=>{
        const dartOverrideCmd = Deno.env.get("QUARTO_DART_SASS");
        if (dartOverrideCmd) {
            if (!existsSync(dartOverrideCmd)) {
                warnOnce(`Specified QUARTO_DART_SASS does not exist, using built in dart sass.`);
            } else {
                //throw new Error(`fin "${dartOverrideCmd}"`);
                console.log(dartOverrideCmd);
                return dartOverrideCmd;
            }
        }
        const command = Deno.build.os === "windows" ? "sass.bat" : "sass";
        return toolsPath(join3("dart-sass", command));
    };
    const sass = resolvePath();
    const cmd = [
        sass,
        ...args,
    ];
    const result = await execProcess({
        cmd,
        stdout: "piped",
        stderr: "piped"
    });
    if (result.success) {
        if (result.stderr) {
            info(result.stderr);
        }
        return result.stdout;
    } else {
        const errLines = lines(result.stderr || "");
        const errMsg = errLines.slice(0, errLines.length - 2).join("\n");
        throw new Error("Theme file compilation failed:\n\n" + errMsg);
    }
}
```
I suggest initializing quarto at version 1.1.189 or else we have to reinvent the wheel.

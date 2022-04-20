From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: josm: Scripting plugin clipboard fails with `IllegalAccessException`
Date: Wed, 20 Apr 2022 10:48:47 +0000
Message-ID: <169233.c1103792327@nixpkgs.nixlore.dev>
In-Reply-To: <169233@nixpkgs.nixlore.dev>
References: <169233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169233#issuecomment-1103792327
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, your solution works for me. That's why `extraJavaOpts` parameter exists, since we can't test JOSM with all existing plugins, some of them require special tweaking. Some more tweaks:
https://github.com/JOSM/josm/blob/2d224605607e50335c8ff1ff319e10b41ce4f49f/native/linux/latest/usr/bin/josm-latest#L61-L68
```sh
    if [[ "${JAVACMD}" =~ 'java-9' ]] || [[ "${JAVACMD}" =~ 'java-10' ]]; then
        JAVA_OPTS="--add-modules java.activation,java.se.ee $JAVA_OPTS"
    elif [[ "${JAVACMD}" =~ 'java-1' ]]; then
        JAVA_OPTS="--module-path /usr/share/openjfx/lib --add-modules java.scripting,java.sql,javafx.controls,javafx.media,javafx.swing,javafx.web $JAVA_OPTS"
        JAVA_OPTS="$JAVA_OPTS --add-exports=java.base/sun.security.action=ALL-UNNAMED"
        JAVA_OPTS="$JAVA_OPTS --add-exports=java.desktop/com.sun.imageio.plugins.jpeg=ALL-UNNAMED"
        JAVA_OPTS="$JAVA_OPTS --add-exports=java.desktop/com.sun.imageio.spi=ALL-UNNAMED"
    fi
```
I don't thing this is a real bug. We can add it as an example of `extraJavaOpts`.

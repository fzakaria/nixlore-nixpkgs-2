From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Wed, 22 Dec 2021 20:50:52 +0000
Message-ID: <94032.c999872645@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-999872645
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seeing the same but in `~/.local/share/DaVinciResolve/logs/ResolveDebug.txt` I see the following errors:

```bash
cat ResolveDebug.txt | grep ERROR
```

``` bash
0x7f2d23a826c0 | GPUDetect            | ERROR | 2021-12-22 12:44:04,229 | X11 logs not found.
0x7f2d23a826c0 | GPUDetect            | ERROR | 2021-12-22 12:44:04,238 | No Main Display GPU found and no monitors found to match, defaulting to gpu:3f233b50.1d30eeab.
0x7f2cc97fe640 | IO                   | ERROR | 2021-12-22 12:44:04,535 | The selected Nvidia GPU has no decode capability
0x7f2c902a7640 | SyManager            | ERROR | 2021-12-22 12:44:04,612 | Failed to connect to panel socket
0x7f2c902a7640 | SyManager            | ERROR | 2021-12-22 12:44:04,612 | DRIVER: open /var/tmp/davinci_socket failed
0x7f2c902a7640 | SyManager            | ERROR | 2021-12-22 12:44:06,314 | Failed to connect to panel socket
0x7f2c664d2640 | UI                   | ERROR | 2021-12-22 12:44:08,273 | UiAutoUpdateController: Failed to get response from server (responseCode:2) (httpStatus:-1) (response:)
0x7f2d23a826c0 | UI                   | ERROR | 2021-12-22 12:44:09,641 | Failed to find text 'Apple ProRes' in combo-box
0x7f2d23a826c0 | UI                   | ERROR | 2021-12-22 12:44:09,649 | Failed to find text 'Apple ProRes' in combo-box
0x7f2d23a826c0 | UI                   | ERROR | 2021-12-22 12:44:09,649 | Failed to find text 'Apple ProRes' in combo-box
0x7f2d23a826c0 | UI                   | ERROR | 2021-12-22 12:44:09,650 | Failed to find text 'Apple ProRes' in combo-box
0x7f2cad5ae640 | CrashReport          | ERROR | 2021-12-22 12:44:09,991 | Compress() : Failed to add file:/home/*********/.local/share/DaVinciResolve/configs/UI.preset to archive.
```

Im assuming panel socket is in reference to the physical panel one can get from Blackmagic. I see some udev stuff sprinkled throughout the AUR PKGBUILD such as this:
```bash
prepare()
{
        # Remove udev rules (The official installer does not remove these files. This leads to the conflict "exists in the file system".)
        confiles=$(find /usr/lib/udev/rules.d -name 75-davincipanel.rules -o -name 75-sdx.rules 2> /dev/null | awk -F/ '{print $NF}'
               find /opt/resolve/configs -name log-conf.xml -o -name config.dat 2> /dev/null | awk -F/ '{print $NF}'
               )
        if [ "${confiles}" ]; then
                echo -e "\033[1m==> The file(s) $(echo ${confiles} | xargs | sed 's/ /, /g') already exist in your filesystem.\033[0m"
                echo -e "\033[1m==> This can lead to a conflict and the installation will fail.\033[0m"
                echo -e "\033[1m==> Please restart the installation with the --overwrite option.\033[0m"
        fi
}
```

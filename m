From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parallel: please remove or fix
Date: Sat, 23 Jan 2021 12:18:44 +0000
Message-ID: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
GNU parallel (currently packaged as "parallel" and "parallel-full") is nagware, and violates both the GNU policy and the GPL.
(see also: https://bugs.launchpad.net/ubuntu/+source/parallel/+bug/1779764, https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=597050#75), and breaks scripts:

- It illegaly requires its users to
  - either cite an scientific article of the author if GNU parallel is used (directly or indirectly) for processing ones own data for a scientific article. This is:
    - illegal under GPL
    - illegal under GNU policies
    -  wrong from the scientific view / wrong according to scientific citing rules
       (Yes, academic tradition requires you to cite works you base your article on. But only using a software, which only speeds up the processing (and not even has any influence on the result), definitely does not fall in this category. It would be wrong to cite this software -- otherwise you would also have to cite your OS, bash, ls, your monitor and keyboard manufacturer etc.)
  - or pay 10000€ (which is also illegal under GPL and threatens and nags its users)
  - promise to cite (type 'will cite') to make the nagging message disappar.

- It breaks scripts which parse the output, since you have to run 'parallel --citation' for every user on every system to prevent that the scripts break.

In addition, there's a simpler, less buggy alternative "parallel" program in moreutils.

So, please:
- either remove parallel and parallel-full from the package-repository
- or at least move it to the "unfree"-part and fix the licence to non-free

**To Reproduce**
1. install GNU parallel: nix-env -iA nixos.parallel
2. run parallel: $parallel
   ```
   Academic tradition requires you to cite works you base your article on.
   If you use programs that use GNU Parallel to process data for an article in a
   scientific publication, please cite:

     Tange, O. (2020, August 22). GNU Parallel 20200822 ('Beirut').
     Zenodo. https://doi.org/10.5281/zenodo.3996295

   This helps funding further development; AND IT WON'T COST YOU A CENT.
   If you pay 10000 EUR you should feel free to use GNU Parallel without citing.

   More about funding GNU Parallel and the citation notice:
   https://www.gnu.org/software/parallel/parallel_design.html#Citation-notice

   To silence this citation notice: run 'parallel --citation' once.
   ```
   This is shown on every invocation, and breaks scripts.

3. uninstall GNU parallel again: nix-env -e parallel
4. install moreutils, if you need parallel: nix-env -iA nixos.moreutils


**Notify maintainers**
@pSub @vrthra @tomberek 

**Metadata**
 - system: `"x86_64-linux"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110584

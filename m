From: "apo-llonx" <apo-llonx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ethminer fails to compile on the master branch
Date: Mon, 09 Aug 2021 03:20:59 +0000
Message-ID: <133215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133215
X-GitHub-Login: apo-llonx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On the master branch ethminer fails to compile with messages about missing get_global_epoch_context from ethash namespace.

### Steps To Reproduce
Attempt to build ethminer on master branch.

### Expected behavior
Successful compilation.

### Solution
Root of the failure is in changes done to the structure of the dependency chfast/ethash; specifically, 0.6.0 -> 0.7.0.
Patching the libethcore/EthashAux.h file in the ethminer repo, by adding
`#include <ethash/global_context.hpp>`
to the headers, and the libethcore/CMakeLists.txt file by changing the line
`target_link_libraries(ethcore PUBLIC devcore ethash::ethash PRIVATE hwmon)`
to
`target_link_libraries(ethcore PUBLIC devcore ethash::ethash ethash::global-context PRIVATE hwmon)`
does the job.

### Notify maintainers
@Atemu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133215

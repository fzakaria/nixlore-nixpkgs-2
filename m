From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use platformio for zephyr framework builds
Date: Fri, 17 Sep 2021 17:50:57 +0000
Message-ID: <133185.c921975610@nixpkgs.nixlore.dev>
In-Reply-To: <133185@nixpkgs.nixlore.dev>
References: <133185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133185#issuecomment-921975610
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am seeing the same error trying to use an `esp32-c3-devkitm-1` board.

```
Processing esp32-c3-devkitm-1 (platform: espressif32; board: esp32-c3-devkitm-1; framework: espidf)
--------------------------------------------------------------------------------------------------------------
Verbose mode can be enabled via `-v, --verbose` option                                                        
CONFIGURATION: https://docs.platformio.org/page/boards/espressif32/esp32-c3-devkitm-1.html                    
PLATFORM: Espressif 32 (3.3.2) > Espressif ESP32-C3-DevKitM-1                                                 
HARDWARE: ESP32C3 160MHz, 320KB RAM, 4MB Flash                                                                
DEBUG: Current (esp-prog) External (esp-prog, iot-bus-jtag, jlink, minimodule, olimex-arm-usb-ocd, olimex-arm-usb-ocd-h, olimex-arm-usb-tiny-h, olimex-jtag-tiny, tumpa)                                                    
PACKAGES:                                                                                                     
 - framework-espidf 3.40300.0 (4.3.0)                                                                         
 - tool-cmake 3.16.4                                                                                          
 - tool-esptoolpy 1.30100.210531 (3.1.0)                                                                      
 - tool-ninja 1.7.1                                                                                           
 - toolchain-riscv-esp 1.80400.0 (8.4.0)                                                                      
/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/bin/python3.9: No module named pip                  
CalledProcessError: Command '['/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/bin/python3.9', '-m', 'pip', 'list', '--format=json']' returned non-zero exit status 1.:                                           
  File "/nix/store/60wpsxpdbj5i2cpqn2wdppia0r6azw2i-platformio-5.1.1/lib/python3.9/site-packages/platformio/builder/main.py", line 177:                                                                                     
    env.SConscript("$BUILD_SCRIPT")                                                                           
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Script/SConscript.py", line 591:
    return _SConscript(self.fs, *files, **subst_kw)                                                           
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Script/SConscript.py", line 280:
    exec(compile(scriptdata, scriptname, 'exec'), call_stack[-1].globals)                                     
  File "/home/acowley/.platformio/platforms/espressif32/builder/main.py", line 218:                           
    target_elf = env.BuildProgram()                                                                           
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Util.py", line 658:             
    return self.method(*nargs, **kwargs)                                                                      
  File "/nix/store/60wpsxpdbj5i2cpqn2wdppia0r6azw2i-platformio-5.1.1/lib/python3.9/site-packages/platformio/builder/tools/platformio.py", line 61:                                                                          
    env.ProcessProgramDeps()                                                                                  
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Util.py", line 658:             
    return self.method(*nargs, **kwargs)                                                                      
  File "/nix/store/60wpsxpdbj5i2cpqn2wdppia0r6azw2i-platformio-5.1.1/lib/python3.9/site-packages/platformio/builder/tools/platformio.py", line 127:                                                                         
    env.BuildFrameworks(env.get("PIOFRAMEWORK"))                                                              
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Util.py", line 658:             
    return self.method(*nargs, **kwargs)                                                                      
  File "/nix/store/60wpsxpdbj5i2cpqn2wdppia0r6azw2i-platformio-5.1.1/lib/python3.9/site-packages/platformio/builder/tools/platformio.py", line 342:
    SConscript(env.GetFrameworkScript(f), exports="env")
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Script/SConscript.py", line 654:
    return method(*args, **kw)
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Script/SConscript.py", line 591:
    return _SConscript(self.fs, *files, **subst_kw)
  File "/home/acowley/.platformio/packages/tool-scons/scons-local-4.1.0/SCons/Script/SConscript.py", line 280:
    exec(compile(scriptdata, scriptname, 'exec'), call_stack[-1].globals)
  File "/home/acowley/.platformio/platforms/espressif32/builder/frameworks/espidf.py", line 1045:
    install_python_deps()
  File "/home/acowley/.platformio/platforms/espressif32/builder/frameworks/espidf.py", line 1006:
    installed_packages = _get_installed_pip_packages()
  File "/home/acowley/.platformio/platforms/espressif32/builder/frameworks/espidf.py", line 986:
    pip_output = subprocess.check_output(
  File "/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/lib/python3.9/subprocess.py", line 424:
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
  File "/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/lib/python3.9/subprocess.py", line 528:
    raise CalledProcessError(retcode, process.args,
========================================= [FAILED] Took 1.08 seconds =========================================
```

Edit: For what it's worth, adding `pip` and `wheel` to `core.nix` for `platformio` gets further in the esp32-c3 setup, but then errors out with,

```
fatal: not a git repository (or any parent up to mount point /)
```

so more work is needed.

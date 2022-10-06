From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] python3Packages.protobuf: fix drv version
Date: Thu, 06 Oct 2022 13:23:53 +0000
Message-ID: <194111.c1270041079@nixpkgs.nixlore.dev>
In-Reply-To: <194111@nixpkgs.nixlore.dev>
References: <194111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194111#issuecomment-1270041079
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running nixpkgs-review on this pull request, but I am also running out of memory (16GB seems not enough).
From what I was able to build before the OOM killer came:
- `y78f3hixj2banpcm0knq503qi6s7nll7-python3.10-marshmallow-dataclass-8.5.8.drv` and `85irq998pzw4c5gq9x875c7kgkd052aa-python3.9-marshmallow-dataclass-8.5.8.drv` failed to build with exit code 1:

Logs
```
[...]
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/marshmallow_dataclass
copying marshmallow_dataclass/typing.py -> build/lib/marshmallow_dataclass
copying marshmallow_dataclass/union_field.py -> build/lib/marshmallow_dataclass
copying marshmallow_dataclass/lazy_class_attribute.py -> build/lib/marshmallow_dataclass
copying marshmallow_dataclass/__init__.py -> build/lib/marshmallow_dataclass
copying marshmallow_dataclass/mypy.py -> build/lib/marshmallow_dataclass
copying marshmallow_dataclass/collection_field.py -> build/lib/marshmallow_dataclass
copying marshmallow_dataclass/py.typed -> build/lib/marshmallow_dataclass
/nix/store/pvj5zdmjn9x150p9knf192k4jqzb9jcy-python3.10-setuptools-65.3.0/lib/python3.10/site-packages/setuptools/command/install.py:34:>
  warnings.warn(
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/marshmallow_dataclass
copying build/lib/marshmallow_dataclass/typing.py -> build/bdist.linux-x86_64/wheel/marshmallow_dataclass
copying build/lib/marshmallow_dataclass/union_field.py -> build/bdist.linux-x86_64/wheel/marshmallow_dataclass
copying build/lib/marshmallow_dataclass/py.typed -> build/bdist.linux-x86_64/wheel/marshmallow_dataclass
copying build/lib/marshmallow_dataclass/lazy_class_attribute.py -> build/bdist.linux-x86_64/wheel/marshmallow_dataclass
copying build/lib/marshmallow_dataclass/__init__.py -> build/bdist.linux-x86_64/wheel/marshmallow_dataclass
copying build/lib/marshmallow_dataclass/mypy.py -> build/bdist.linux-x86_64/wheel/marshmallow_dataclass
copying build/lib/marshmallow_dataclass/collection_field.py -> build/bdist.linux-x86_64/wheel/marshmallow_dataclass
running install_egg_info
running egg_info
creating marshmallow_dataclass.egg-info
writing marshmallow_dataclass.egg-info/PKG-INFO
writing dependency_links to marshmallow_dataclass.egg-info/dependency_links.txt
writing requirements to marshmallow_dataclass.egg-info/requires.txt
writing top-level names to marshmallow_dataclass.egg-info/top_level.txt
writing manifest file 'marshmallow_dataclass.egg-info/SOURCES.txt'
reading manifest file 'marshmallow_dataclass.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
...skipping...
        validator_b = SimpleValidator()
        validator_c = SimpleValidator()
        validator_d = SimpleValidator()

        CustomTypeOneValidator = NewType(
            "CustomTypeOneValidator", str, validate=validator_a
        )
        CustomTypeNoneValidator = NewType("CustomTypeNoneValidator", str, validate=None)
        CustomTypeMultiValidator = NewType(
            "CustomTypeNoneValidator", str, validate=[validator_a, validator_b]
        )

        @dataclasses.dataclass
        class A:
            data: CustomTypeNoneValidator = dataclasses.field()

>       schema_a = class_schema(A)()

tests/test_class_schema.py:319:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
marshmallow_dataclass/__init__.py:356: in class_schema
    return _internal_class_schema(clazz, base_schema, clazz_frame)
marshmallow_dataclass/__init__.py:402: in _internal_class_schema
    attributes.update(
marshmallow_dataclass/__init__.py:405: in <genexpr>
    field_for_schema(
marshmallow_dataclass/__init__.py:729: in field_for_schema
    or _internal_class_schema(typ, base_schema, typ_frame)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

clazz = <function NewType.<locals>.new_type at 0x7ffff6181c60>
base_schema = None
clazz_frame = <frame at 0x8e4260, file '/build/source/tests/test_class_schema.py', line 319, code test_validator_stacking>

    @lru_cache(maxsize=MAX_CLASS_SCHEMA_CACHE_SIZE)
    def _internal_class_schema(
        clazz: type,
        base_schema: Optional[Type[marshmallow.Schema]] = None,
        clazz_frame: types.FrameType = None,
    ) -> Type[marshmallow.Schema]:
        _RECURSION_GUARD.seen_classes[clazz] = clazz.__name__
        try:
            # noinspection PyDataclass
            fields: Tuple[dataclasses.Field, ...] = dataclasses.fields(clazz)
        except TypeError:  # Not a dataclass
            try:
                warnings.warn(
                    "****** WARNING ****** "
                    f"marshmallow_dataclass was called on the class {clazz}, which is not a dataclass. "
                    "It is going to try and convert the class into a dataclass, which may have "
                    "undesirable side effects. To avoid this message, make sure all your classes and "
                    "all the classes of their fields are either explicitly supported by "
                    "marshmallow_dataclass, or define the schema explicitly using "
                    "field(metadata=dict(marshmallow_field=...)). For more information, see "
                    "https://github.com/lovasoa/marshmallow_dataclass/issues/51 "
                    "****** WARNING ******"
                )
                created_dataclass: type = dataclasses.dataclass(clazz)
                return _internal_class_schema(created_dataclass, base_schema, clazz_frame)
            except Exception:
>               raise TypeError(
                    f"{getattr(clazz, '__name__', repr(clazz))} is not a dataclass and cannot be turned into one."
                )
E               TypeError: CustomTypeNoneValidator is not a dataclass and cannot be turned into one.

marshmallow_dataclass/__init__.py:387: TypeError
=========================== short test summary info ============================
FAILED tests/test_class_schema.py::TestClassSchema::test_validator_stacking
================== 1 failed, 89 passed, 1 deselected in 2.44s ==================
...skipping...
        validator_b = SimpleValidator()
        validator_c = SimpleValidator()
        validator_d = SimpleValidator()

        CustomTypeOneValidator = NewType(
            "CustomTypeOneValidator", str, validate=validator_a
        )
        CustomTypeNoneValidator = NewType("CustomTypeNoneValidator", str, validate=None)
        CustomTypeMultiValidator = NewType(
            "CustomTypeNoneValidator", str, validate=[validator_a, validator_b]
        )

        @dataclasses.dataclass
        class A:
            data: CustomTypeNoneValidator = dataclasses.field()

>       schema_a = class_schema(A)()

tests/test_class_schema.py:319:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
marshmallow_dataclass/__init__.py:356: in class_schema
    return _internal_class_schema(clazz, base_schema, clazz_frame)
marshmallow_dataclass/__init__.py:402: in _internal_class_schema
    attributes.update(
marshmallow_dataclass/__init__.py:405: in <genexpr>
    field_for_schema(
marshmallow_dataclass/__init__.py:729: in field_for_schema
    or _internal_class_schema(typ, base_schema, typ_frame)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

clazz = <function NewType.<locals>.new_type at 0x7ffff6181c60>
base_schema = None
clazz_frame = <frame at 0x8e4260, file '/build/source/tests/test_class_schema.py', line 319, code test_validator_stacking>

    @lru_cache(maxsize=MAX_CLASS_SCHEMA_CACHE_SIZE)
    def _internal_class_schema(
        clazz: type,
        base_schema: Optional[Type[marshmallow.Schema]] = None,
        clazz_frame: types.FrameType = None,
    ) -> Type[marshmallow.Schema]:
        _RECURSION_GUARD.seen_classes[clazz] = clazz.__name__
        try:
            # noinspection PyDataclass
            fields: Tuple[dataclasses.Field, ...] = dataclasses.fields(clazz)
        except TypeError:  # Not a dataclass
            try:
                warnings.warn(
                    "****** WARNING ****** "
                    f"marshmallow_dataclass was called on the class {clazz}, which is not a dataclass. "
                    "It is going to try and convert the class into a dataclass, which may have "
                    "undesirable side effects. To avoid this message, make sure all your classes and "
                    "all the classes of their fields are either explicitly supported by "
                    "marshmallow_dataclass, or define the schema explicitly using "
                    "field(metadata=dict(marshmallow_field=...)). For more information, see "
                    "https://github.com/lovasoa/marshmallow_dataclass/issues/51 "
                    "****** WARNING ******"
                )
                created_dataclass: type = dataclasses.dataclass(clazz)
                return _internal_class_schema(created_dataclass, base_schema, clazz_frame)
            except Exception:
>               raise TypeError(
                    f"{getattr(clazz, '__name__', repr(clazz))} is not a dataclass and cannot be turned into one."
                )
E               TypeError: CustomTypeNoneValidator is not a dataclass and cannot be turned into one.

marshmallow_dataclass/__init__.py:387: TypeError
=========================== short test summary info ============================
FAILED tests/test_class_schema.py::TestClassSchema::test_validator_stacking
================== 1 failed, 89 passed, 1 deselected in 2.44s ==================
```
- `29vg1dnvqfifr0irnsvnxriqjffdw31m-python3.10-biliass-1.3.5.drv` failed with exit code 1:

Logs
```
[...]
adding 'tests/test_protobuf.py'
adding 'tests/test_xml.py'
adding 'biliass-1.3.5.dist-info/LICENSE'
adding 'biliass-1.3.5.dist-info/METADATA'
adding 'biliass-1.3.5.dist-info/WHEEL'
adding 'biliass-1.3.5.dist-info/entry_points.txt'
adding 'biliass-1.3.5.dist-info/top_level.txt'
adding 'biliass-1.3.5.dist-info/zip-safe'
adding 'biliass-1.3.5.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/biliass-1.3.5/dist /build/biliass-1.3.5
Processing ./biliass-1.3.5-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement protobuf>=4.21.0 (from biliass) (from versions: none)
ERROR: No matching distribution found for protobuf>=4.21.0
```
